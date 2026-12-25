#pragma once

#define SLJIT_EXECUTABLE_ALLOCATOR 0
#define SLJIT_MALLOC_EXEC(size, allocator_data) ((void*)0)
#define SLJIT_FREE_EXEC(ptr, allocator_data) ((void)0)
