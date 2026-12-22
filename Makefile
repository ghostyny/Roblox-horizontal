TARGET = iphone:clang:latest:14.0
ARCHS = arm64
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = RobloxPortrait
RobloxPortrait_FILES = Tweak.x
RobloxPortrait_FRAMEWORKS = UIKit
RobloxPortrait_LOGOS_DEFAULT_GENERATOR = internal
include $(THEOS_MAKE_PATH)/tweak.mk
