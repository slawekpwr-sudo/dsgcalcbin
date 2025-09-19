.class Lcom/yanhua/femv2/activity/ShopActivity$7$1;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity$7;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/ShopActivity$7;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

.field final synthetic val$tmpurl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity$7;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 810
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/ShopActivity$7;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->val$tmpurl:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-nez p4, :cond_0

    .line 814
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/ShopActivity$7;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShopActivity$7;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1300(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/util/Stack;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->val$tmpurl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 815
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/ShopActivity$7;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShopActivity$7;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->loadHtmlIndex()V

    .line 816
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p4, p1, :cond_1

    .line 818
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$7$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_1
    :goto_0
    return-void
.end method
