#include "transform.hpp"
const Transform &get_transform() {
    static const Add add;
    return add;
}
