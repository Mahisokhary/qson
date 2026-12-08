#include <test.internal.h>

extern bool test_qson_deserialize();
extern bool test_qson_serialize();

int main() {
	bool success = 1;
	success &= test_qson_deserialize();
	success &= test_qson_serialize();
	return !success;
}
