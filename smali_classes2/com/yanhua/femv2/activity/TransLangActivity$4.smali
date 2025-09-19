.class Lcom/yanhua/femv2/activity/TransLangActivity$4;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/OnOptionsSelectChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->initPickView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TransLangActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsSelectChanged(III)V
    .locals 2

    if-ne p1, p2, :cond_0

    .line 250
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    const p2, 0x7f100200

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 251
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$300(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$400(Lcom/yanhua/femv2/activity/TransLangActivity;)I

    move-result p2

    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$500(Lcom/yanhua/femv2/activity/TransLangActivity;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->setSelectOptions(II)V

    return-void

    .line 254
    :cond_0
    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$402(Lcom/yanhua/femv2/activity/TransLangActivity;I)I

    .line 255
    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$502(Lcom/yanhua/femv2/activity/TransLangActivity;I)I

    .line 256
    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$700(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object p3

    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$600(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$900(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p3, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$800(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$4;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$500(Lcom/yanhua/femv2/activity/TransLangActivity;)I

    move-result p2

    const-string p3, "last_des_index_key"

    invoke-virtual {p1, p3, p2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    return-void
.end method
