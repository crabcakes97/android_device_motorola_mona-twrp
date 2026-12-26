// Codex was used to make this diagnostic at sammyz's direction.
#include <android/hardware/boot/1.0/IBootControl.h>
#include <cstdio>

int main(int argc, char** /*argv*/) {
    using android::hardware::boot::V1_0::IBootControl;
    auto hal = IBootControl::getService();
    if (hal == nullptr) {
        std::fprintf(stderr, "Boot control HAL unavailable\n");
        return 1;
    }
    auto current = hal->getCurrentSlot();
    auto count = hal->getNumberSlots();
    if (!current.isOk() || !count.isOk()) return 2;
    unsigned slot = current;
    std::printf("slots=%u current=%u\n", static_cast<unsigned>(count), slot);
    return argc == 1 ? 0 : 4;
}
