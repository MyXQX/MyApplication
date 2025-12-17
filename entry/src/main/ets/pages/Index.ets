@Entry
@Component
struct Index {
  @State tasks: string[] = ['学习OpenHarmony', '完成作业']; // 初始数据
  @State inputValue: string = '';

  build() {
    Column() {
      Text('我的待办清单')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 20 })

      // 输入区域
      Row() {
        TextInput({ placeholder: '输入新任务...', text: this.inputValue })
          .onChange((value) => {
            this.inputValue = value;
          })
          .width('70%')
          .height(40)

        Button('添加')
          .onClick(() => {
            if (this.inputValue !== '') {
              this.tasks.push(this.inputValue); // 添加到数组
              this.inputValue = ''; // 清空输入框
            }
          })
          .width('20%')
          .margin({ left: 10 })
      }
      .padding(10)

      // 列表区域
      List({ space: 10 }) {
        ForEach(this.tasks, (item: string, index: number) => {
          ListItem() {
            Row() {
              Text(`${index + 1}. ${item}`)
                .fontSize(18)
                .width('80%')

              // 删除按钮
              Button('删除')
                .backgroundColor(Color.Red)
                .height(30)
                .fontSize(12)
                .onClick(() => {
                  this.tasks.splice(index, 1); // 从数组删除
                })
            }
            .width('100%')
            .padding(15)
            .backgroundColor(0xF0F0F0) // 浅灰色背景
            .borderRadius(10)
          }
        })
      }
      .layoutWeight(1) // 占用剩余空间
      .width('95%')
      .margin({ top: 10 })
    }
    .width('100%')
    .height('100%')
  }
}