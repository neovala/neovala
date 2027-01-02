delegate int TaskFunc ();
delegate int RunnerFunc (owned TaskFunc task, int id);
delegate int PairRunnerFunc (owned TaskFunc first, owned TaskFunc second);

class Tracker : Object {
	public int base_val;

	public Tracker (int base_val) {
		this.base_val = base_val;
	}
}

int run_task (owned TaskFunc task, int id) {
	assert (id == 42);
	return task () + id;
}

int run_pair (owned TaskFunc first, owned TaskFunc second) {
	return first () + second ();
}

void main () {
	var t1 = new Tracker (10);
	assert (t1.ref_count == 1);
	{
		RunnerFunc runner = run_task;
		int res = runner (() => t1.base_val, 42);
		assert (res == 52);
	}
	assert (t1.ref_count == 1);

	var t2 = new Tracker (20);
	var t3 = new Tracker (30);
	assert (t2.ref_count == 1);
	assert (t3.ref_count == 1);
	{
		PairRunnerFunc pair_runner = run_pair;
		int res = pair_runner (() => t2.base_val, () => t3.base_val);
		assert (res == 50);
	}
	assert (t2.ref_count == 1);
	assert (t3.ref_count == 1);
}
