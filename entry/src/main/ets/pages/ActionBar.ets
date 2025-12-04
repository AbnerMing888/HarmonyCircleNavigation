/**
 *AUTHOR:AbnerMing
 *DATE:2025/12/2
 *INTRODUCE:标题栏
 */
@ComponentV2
export struct ActionBar {
  @Param title: string = ""

  build() {
    RelativeContainer() {
      Text("返回")
        .onClick(() => {
          this.getUIContext().getRouter().back()
        })
        .margin({ left: 10 })
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center }
        })
      Text(this.title)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }.width("100%")
    .height(44)
  }
}