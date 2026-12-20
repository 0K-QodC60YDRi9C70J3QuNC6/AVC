#pragma once
#include <cstdint>
struct Transform {
    virtual uint32_t operator()(uint32_t x) const = 0;
};
struct Add final : Transform {
    uint32_t operator()(uint32_t x) const override { return x+1; }
};
const Transform &get_transform();
