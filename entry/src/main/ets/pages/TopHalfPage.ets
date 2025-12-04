import { CircleNavigation, CircleType } from '@abner/circle_navigation'
import { ActionBar } from './ActionBar'

/**
 *AUTHOR:AbnerMing
 *DATE:2025/12/2
 *INTRODUCE:上半边
 */

@Entry
@ComponentV2
struct TopHalfPage {
  @Local clickStatus: boolean = false

  @Builder
  parentLayout() {
    Column() {

    }
    .width(100)
    .height(100)
    .borderRadius(100)
    .backgroundColor(Color.Red)
    .onClick(() => {
      //点击
      this.clickStatus = !this.clickStatus
    })
  }

  @Builder
  childLayout(position: number) {
    Column() {
      Text((position + 1).toString())
        .fontColor(Color.White)
        .fontWeight(FontWeight.Bold)
    }
    .justifyContent(FlexAlign.Center)
    .width(50)
    .height(50)
    .borderRadius(50)
    .backgroundColor(Color.Red)
  }

  build() {
    RelativeContainer() {
      ActionBar({ title: "上半边" })
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })

      //默认
      CircleNavigation({
        circleType: CircleType.TOP_HALF,
        quantity: 4
      })
        .id("top_default")
        .margin({ top: 150 })
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })

      //自定义
      CircleNavigation({
        circleType: CircleType.TOP_HALF,
        quantity: 4,
        radius: 100, //半径参数
        circleOffset: 0.4, //偏移量参数
        clickStatus: this.clickStatus,
        parentLayout: () => {
          this.parentLayout()
        },
        childLayout: (position: number) => {
          this.childLayout(position)
        },
      })
        .margin({ top: 150 })
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center },
          top: { anchor: 'top_default', align: VerticalAlign.Bottom }
        })
    }
    .height('100%')
    .width('100%')
    .padding({ bottom: 50 })
  }
}