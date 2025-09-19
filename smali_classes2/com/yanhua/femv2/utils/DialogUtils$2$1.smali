.class Lcom/yanhua/femv2/utils/DialogUtils$2$1;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/utils/DialogUtils$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils$2;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$2$1;->this$1:Lcom/yanhua/femv2/utils/DialogUtils$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 108
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$2$1;->this$1:Lcom/yanhua/femv2/utils/DialogUtils$2;

    iget-object p1, p1, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;

    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2$1;->this$1:Lcom/yanhua/femv2/utils/DialogUtils$2;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;->onClosed(Landroid/app/Dialog;)V

    return-void
.end method
