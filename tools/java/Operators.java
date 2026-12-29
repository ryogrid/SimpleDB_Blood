import java.util.*;
import simpledb.buffer.*;
import simpledb.index.btree.*;
import simpledb.index.planner.*;
import simpledb.materialize.*;
import simpledb.metadata.*;
import simpledb.multibuffer.*;
import simpledb.opt.*;
import simpledb.plan.*;
import simpledb.query.*;
import simpledb.record.*;
import simpledb.server.*;
import simpledb.tx.*;

/**
 * Exercises the parts of SimpleDB that its default configuration does not use: the heuristic, better
 * and index planners, the B-tree, and the operators for sorting, grouping, materializing and
 * multi-buffer products. tools/blood/operators_main.blood does the same.
 */
public class Operators {
   static SimpleDB db;
   static MetadataMgr mdm;
   static int seed = 12345;

   static int rand(int n) {
      seed = (int) ((seed * 1103515245L + 12345L) & 0x7fffffffL);
      return (seed >>> 8) % n;
   }

   public static void main(String[] args) {
      db = new SimpleDB("opsdb", 400, 64);
      Transaction tx = db.newTx();
      mdm = new MetadataMgr(true, tx);
      Planner planner = new Planner(new HeuristicQueryPlanner(mdm), new IndexUpdatePlanner(mdm));
      Planner better = new Planner(new BetterQueryPlanner(mdm), new BasicUpdatePlanner(mdm));
      String[] setup = {
         "create table student(sid int, sname varchar(10), majorid int, gradyear int)",
         "create table dept(did int, dname varchar(8))",
         "create table enroll(eid int, studentid int, grade varchar(2))",
         "create index idxmajor on student(majorid)",
         "create index idxsid on student(sid)",
         "create index idxname on student(sname)",
         "create index idxstud on enroll(studentid)" };
      for (String s : setup)
         planner.executeUpdate(s, tx);
      tx.commit();

      tx = db.newTx();
      for (int i=0; i<8; i++)
         planner.executeUpdate("insert into dept(did, dname) values(" + (i*10) + ", 'dept" + i + "')", tx);
      tx.commit();
      for (int i=0; i<90; i++) {
         tx = db.newTx();
         planner.executeUpdate("insert into student(sid, sname, majorid, gradyear) values(" + i + ", 'st" + rand(40)
               + "', " + (rand(8)*10) + ", " + (2018+rand(5)) + ")", tx);
         planner.executeUpdate("insert into enroll(eid, studentid, grade) values(" + (1000+i) + ", " + rand(90)
               + ", '" + (char)('A'+rand(5)) + "')", tx);
         tx.commit();
      }
      String[] queries = {
         "select sid, sname from student where majorid = 20",
         "select sid, majorid from student where sname = 'st7'",
         "select sname, dname from student, dept where majorid = did",
         "select sname, dname from dept, student where majorid = did and sid = 17",
         "select sname, grade from student, enroll where sid = studentid and gradyear = 2020",
         "select sname, dname, grade from student, dept, enroll where sid = studentid and majorid = did",
         "select sname, dname, grade from enroll, dept, student where sid = studentid and majorid = did and grade = 'A'",
         "select did, eid from dept, enroll where grade = 'B'",
         "select sid from student where sid = 1000" };
      for (String q : queries) {
         query("heuristic", planner, q);
         query("better", better, q);
      }

      tx = db.newTx();
      int moved = planner.executeUpdate("update student set majorid = 70 where majorid = 20", tx);
      int deleted = planner.executeUpdate("delete from student where gradyear = 2019", tx);
      int renamed = planner.executeUpdate("update student set sname = 'new' where sid = 3", tx);
      tx.commit();
      System.out.println(moved + " updated\n" + deleted + " deleted\n" + renamed + " updated");
      query("heuristic", planner, "select sid, sname from student where majorid = 20");
      query("heuristic", planner, "select sid, sname from student where majorid = 70");
      query("heuristic", planner, "select sid from student where sname = 'new'");
      query("heuristic", planner, "select sname, dname from student, dept where majorid = did");

      operators();
      btree(true);
      btree(false);
      for (int size=0; size<200; size+=7)
         for (int avail=0; avail<12; avail+=3)
            System.out.print(BufferNeeds.bestRoot(avail, size) + "/" + BufferNeeds.bestFactor(avail, size) + " ");
      System.out.println();
      for (int size : new int[] {0, 1, 5, 100, 12345})
         for (int rpb : new int[] {1, 2, 19, 100})
            System.out.print(BTreeIndex.searchCost(size, rpb) + " ");
      System.out.println();
   }

   static void query(String name, Planner planner, String q) {
      Transaction tx = db.newTx();
      System.out.println(name + ": " + q);
      Plan p = planner.createQueryPlan(q, tx);
      print(p, tx);
      tx.commit();
   }

   static void print(Plan p, Transaction tx) {
      System.out.println("B=" + p.blocksAccessed() + " R=" + p.recordsOutput());
      Schema sch = p.schema();
      for (String f : sch.fields())
         System.out.print(f + ":" + sch.type(f) + ":" + sch.length(f) + " V=" + p.distinctValues(f) + "; ");
      System.out.println();
      Scan s = p.open();
      for (int round=0; round<2; round++) {
         int count = 0;
         while (s.next()) {
            count++;
            if (round == 0) {
               for (String f : sch.fields())
                  System.out.print(s.getVal(f) + " ");
               System.out.println();
            }
         }
         System.out.println(count + " records");
         s.beforeFirst();
      }
      s.close();
      System.out.println("available " + tx.availableBuffs());
   }

   static void operators() {
      Transaction tx = db.newTx();
      Plan student = new TablePlan(tx, "student", mdm);
      Plan dept = new TablePlan(tx, "dept", mdm);
      Plan enroll = new TablePlan(tx, "enroll", mdm);
      System.out.println("materialize");
      print(new MaterializePlan(tx, enroll), tx);
      System.out.println("sort by one field");
      print(new SortPlan(tx, student, Arrays.asList("sname")), tx);
      System.out.println("sort by two fields");
      print(new SortPlan(tx, student, Arrays.asList("gradyear", "majorid")), tx);
      System.out.println("group");
      print(new GroupByPlan(tx, student, Arrays.asList("majorid"),
            Arrays.asList(new CountFn("sid"), new MaxFn("gradyear"), new MaxFn("sname"))), tx);
      System.out.println("group by two fields");
      print(new GroupByPlan(tx, student, Arrays.asList("gradyear", "majorid"), Arrays.asList(new CountFn("sid"))), tx);
      System.out.println("group by nothing");
      print(new GroupByPlan(tx, enroll, new ArrayList<String>(), Arrays.asList(new MaxFn("grade"), new CountFn("eid"))), tx);
      System.out.println("multi-buffer product");
      print(new MultibufferProductPlan(tx, dept, enroll), tx);
      System.out.println("optimized product");
      print(new OptimizedProductPlan(student, dept), tx);
      System.out.println("sort of nothing");
      Predicate none = new Predicate(new Term(new Expression("sid"), new Expression(new Constant(-1))));
      try {
         new SortPlan(tx, new SelectPlan(student, none), Arrays.asList("sid")).open();
      }
      catch (RuntimeException e) {
         System.out.println(e.getClass().getName());
      }
      tx.commit();
   }

   /** Fills a B-tree with random and with equal keys, in transactions small enough for the buffers. */
   static void btree(boolean ints) {
      Schema sch = new Schema();
      sch.addIntField("block");
      sch.addIntField("id");
      if (ints)
         sch.addIntField("dataval");
      else
         sch.addStringField("dataval", 10);
      Layout layout = new Layout(sch);
      String name = ints ? "bti" : "bts";
      List<Constant> keys = new ArrayList<>();
      for (int i=0; i<600; i++) {
         int k = (i % 4 == 0) ? 77 : rand(300) - 100;
         Constant c = ints ? new Constant(k) : new Constant("k" + k);
         keys.add(c);
         Transaction tx = db.newTx();
         BTreeIndex idx = new BTreeIndex(tx, name, layout);
         idx.insert(c, new RID(i, i % 7));
         idx.close();
         tx.commit();
      }
      Transaction tx = db.newTx();
      BTreeIndex idx = new BTreeIndex(tx, name, layout);
      for (int i=0; i<600; i+=5)
         idx.delete(keys.get(i), new RID(i, i % 7));
      for (int k=-101; k<202; k+=3) {
         idx.beforeFirst(ints ? new Constant(k) : new Constant("k" + k));
         System.out.print(k + ":");
         while (idx.next())
            System.out.print(" " + idx.getDataRid());
         System.out.println();
      }
      idx.close();
      tx.commit();
   }
}
