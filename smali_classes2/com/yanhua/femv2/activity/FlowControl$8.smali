.class Lcom/yanhua/femv2/activity/FlowControl$8;
.super Landroid/os/Handler;
.source "FlowControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/FlowControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FlowControl;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 529
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$8;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 532
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 533
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "log"

    .line 534
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "gone"

    .line 535
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 536
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$8;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FlowControl;->access$900(Lcom/yanhua/femv2/activity/FlowControl;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 538
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$8;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FlowControl;->access$900(Lcom/yanhua/femv2/activity/FlowControl;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 539
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$8;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FlowControl;->access$900(Lcom/yanhua/femv2/activity/FlowControl;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
