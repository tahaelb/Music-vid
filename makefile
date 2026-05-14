TARGET := iphone:clang:latest:14.0
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Music-vid

Music-vid_FILES = Tweak.x
Music-vid_CFLAGS = -fobjc-arc
Music-vid_FRAMEWORKS = AVFoundation

include $(THEOS_MAKE_PATH)/tweak.mk