package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*

@Test
class TestBasicCover {
    @TestCase
    func test(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("LCover"))
        componentText.click()
        driver.delayMs(3000)
        driver.pressBack()
    }
}