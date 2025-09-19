.class Lcom/yanhua/femv2/ui/DialogUtil$3;
.super Ljava/lang/Object;
.source "DialogUtil.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/DialogUtil;->initTipDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/DialogUtil;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/DialogUtil;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil$3;->this$0:Lcom/yanhua/femv2/ui/DialogUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 147
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil$3;->this$0:Lcom/yanhua/femv2/ui/DialogUtil;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/DialogUtil;->access$000(Lcom/yanhua/femv2/ui/DialogUtil;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil$3;->this$0:Lcom/yanhua/femv2/ui/DialogUtil;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/DialogUtil;->access$100(Lcom/yanhua/femv2/ui/DialogUtil;)Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_0

    .line 149
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil$3;->this$0:Lcom/yanhua/femv2/ui/DialogUtil;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/DialogUtil;->access$100(Lcom/yanhua/femv2/ui/DialogUtil;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
