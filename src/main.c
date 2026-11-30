#include "greet.h"
#include "mini_log.h"

int main(void)
{
    LOG_INFO("starting");
    greet("World");
    return 0;
}
