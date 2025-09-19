.class Lcom/yanhua/femv2/ui/CountDownDialog$1;
.super Landroid/os/CountDownTimer;
.source "CountDownDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/CountDownDialog;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/CountDownDialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/CountDownDialog;JJ)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$1;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$1;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->dismiss()V

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$1;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/CountDownDialog;->call:Lcom/yanhua/femv2/ui/DialogUtil$Callback;

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$1;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/CountDownDialog;->call:Lcom/yanhua/femv2/ui/DialogUtil$Callback;

    invoke-interface {v0}, Lcom/yanhua/femv2/ui/DialogUtil$Callback;->onFinish()V

    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 4

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$1;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/CountDownDialog;->mCountTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x3e8

    div-long/2addr p1, v2

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
