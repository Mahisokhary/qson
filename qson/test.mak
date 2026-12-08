QSON_TEST_OBJS := $(patsubst %,$(BUILD_DIR)/obj/%.o,$(call RESOLVE_TEST_SOURCES,qson,.c))

$(BUILD_DIR)/qson_test: $(QSON_TEST_OBJS) | $(BUILD_DIR)/libqson.so
	$(info > Linking $@)
	gcc $(GCC_FLAGS) $(QSON_TEST_OBJS) -o $@ -lqson

.PHONY: qson_test
qson_test: $(BUILD_DIR)/qson_test
	$<

TEST_TARGETS += qson_test

