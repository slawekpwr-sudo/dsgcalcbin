.class Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;
.super Ljava/lang/Object;
.source "FileMessageProvider.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 555
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "onAttached"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onCanceled(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 550
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "onCanceled"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 569
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "onError"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 570
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p2, p2, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p2}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f10017b

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 571
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$400(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)V

    .line 572
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$500(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 573
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$502(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Landroid/app/Dialog;)Landroid/app/Dialog;

    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 0

    .line 545
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "onProgress"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 560
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "onSuccess"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 561
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object v0, v0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10017c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 562
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$400(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)V

    .line 563
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$500(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 564
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$7;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$502(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Landroid/app/Dialog;)Landroid/app/Dialog;

    return-void
.end method
