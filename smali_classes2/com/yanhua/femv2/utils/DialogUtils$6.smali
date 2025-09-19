.class Lcom/yanhua/femv2/utils/DialogUtils$6;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DialogUtils;

.field final synthetic val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$6;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/DialogUtils$6;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 228
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$6;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object p1, p1, Lcom/yanhua/femv2/utils/DialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 229
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$6;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/yanhua/femv2/utils/DialogUtils;->dialog:Landroid/app/Dialog;

    .line 230
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$6;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;

    if-eqz p1, :cond_0

    .line 231
    invoke-interface {p1}, Lcom/yanhua/femv2/utils/DialogUtils$CallBack;->onSure()V

    :cond_0
    return-void
.end method
