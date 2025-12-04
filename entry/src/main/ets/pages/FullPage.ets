import { CircleNavigation } from '@abner/circle_navigation'
import { ActionBar } from './ActionBar'

/**
 *AUTHOR:AbnerMing
 *DATE:2025/12/2
 *INTRODUCE:全圆
 */

@Entry
@ComponentV2
struct FullPage {
  @Local clickStatus: boolean = false

  @Builder
  parentLayout() {
    Column() {

    }
    .width(100)
    .height(100)
    .borderRadius(100)
    .backgroundColor(Color.Blue)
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
    .backgroundColor(Color.Blue)
  }

  build() {
    RelativeContainer() {
      ActionBar({ title: "全圆" })
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
      //默认带有样式，在实际开发中尽量自己定义，因为默认有可能不符合要求
      CircleNavigation()
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }
    .height('100%')
    .width('100%')
  }
}