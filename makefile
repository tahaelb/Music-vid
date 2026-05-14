TARGET := iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = SpringBoard
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CustomControls
CustomControls_FILES = Tweak.x
CustomControls_CFLAGS = -fobjc-arc
# Add any frameworks the tweak needs here (e.g., UIKit)
CustomControls_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk