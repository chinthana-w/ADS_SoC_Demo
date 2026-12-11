/* memory_array is a single object with byte_elem[1000000000].
   The element type is byte, which this header does not define.
   dpiheader.h (generated, not edited here) declares memory_init,
   memory_read, and memory_write. memory_slave.cpp, named only in a
   commented xsc line in package_ip.tcl, is not in the repository.
   math.h is included and no symbol from it is used in this file.
*/

#include <math.h>

typedef struct {
	//unsigned char byte_elem[1000000000];
	byte byte_elem[1000000000];
} memory_array;