.class Lcom/yanhua/femv2/activity/TransLangActivity$5;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/OnOptionsSelectListener;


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

    .line 235
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsSelect(IIILandroid/view/View;)V
    .locals 1

    .line 238
    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$402(Lcom/yanhua/femv2/activity/TransLangActivity;I)I

    .line 239
    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$502(Lcom/yanhua/femv2/activity/TransLangActivity;I)I

    .line 240
    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p3}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$700(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object p3

    iget-object p4, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p4, p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$600(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$900(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageList()Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p3, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$800(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$5;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$500(Lcom/yanhua/femv2/activity/TransLangActivity;)I

    move-result p2

    const-string p3, "last_des_index_key"

    invoke-virtual {p1, p3, p2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    return-void
.end method
