package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*

@Test
class TestLargeImageComponent {
    @TestCase
    func test(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover2"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(500, 500)
        driver.mouseDrag(Point(100, 200), Point(3000, 4000), speed: 1000)
        driver.delayMs(2000)
        driver.doubleClick(500, 500)
        driver.delayMs(2000)
        let componentImage = driver.findComponent(On().id("showNext"))
        componentImage.click()
        driver.delayMs(2000)
        let componentImage2 = driver.findComponent(On().id("rotate"))
        driver.delayMs(2000)
        driver.pressBack()
        driver.delayMs(2000)
    }

    @TestCase
    func test2(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover3"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(700, 700)
        driver.delayMs(2000)
        driver.pressBack()
        driver.delayMs(2000)
    }

    @TestCase
    func test3(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover4"))
        componentText.click()
        driver.delayMs(1000)
        driver.longClick(700, 700)
        driver.delayMs(3000)
        driver.pressBack()
        driver.delayMs(2000)
    }

    @TestCase
    func test4(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover5"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(600, 600)
        let pointerMatrix: PointerMatrix = PointerMatrix.create(2, 3)
        pointerMatrix.setPoint(0, 0, Point(230, 480))
        pointerMatrix.setPoint(0, 1, Point(250, 380))
        pointerMatrix.setPoint(0, 2, Point(270, 280))
        pointerMatrix.setPoint(1, 0, Point(230, 680))
        pointerMatrix.setPoint(1, 1, Point(240, 580))
        pointerMatrix.setPoint(1, 2, Point(250, 480))
        driver.delayMs(2000)
        driver.pressBack()
        driver.delayMs(2000)
    }

    @TestCase
    func test5(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover6"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(600, 600)
        let pointerMatrix: PointerMatrix = PointerMatrix.create(2, 3)
        pointerMatrix.setPoint(0, 0, Point(830, 880))
        pointerMatrix.setPoint(0, 1, Point(850, 780))
        pointerMatrix.setPoint(0, 2, Point(870, 680))
        pointerMatrix.setPoint(1, 0, Point(830, 980))
        pointerMatrix.setPoint(1, 1, Point(840, 780))
        pointerMatrix.setPoint(1, 2, Point(850, 680))
        driver.delayMs(2000)
        driver.pressBack()
        driver.delayMs(2000)
    }

    @TestCase
    func test6(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover7"))
        componentText.click()
        driver.delayMs(1000)
        driver.click(700, 700)
        driver.delayMs(2000)
        driver.pressBack()
        driver.delayMs(1000)
    }

    @TestCase
    func test7(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover8"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(500, 500)
        driver.mouseDrag(Point(100, 200), Point(3000, 4000), speed: 1000)
        driver.pressBack()
        driver.delayMs(1000)
    }

    @TestCase
    func test8(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover9"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(500, 500)
        driver.mouseDrag(Point(100, 200), Point(3000, 4000), speed: 1000)
        driver.pressBack()
        driver.delayMs(1000)
    }

    @TestCase
    func test9(): Unit {
        let driver = Driver.create()
        let componentText = driver.findComponent(On().id("Cover10"))
        componentText.click()
        driver.delayMs(1000)
        driver.doubleClick(600, 600)
        driver.delayMs(2000)
        driver.pressBack()
        driver.delayMs(1000)
    }
}