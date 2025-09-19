.class Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;
.super Ljava/lang/Object;
.source "ShowFunctionActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShowFunctionActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$000(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$100(Lcom/yanhua/femv2/activity/ShowFunctionActivity;Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 75
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 85
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->getImgPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v3

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->getImgPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSyn(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 86
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$2;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 93
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->finish()V

    return-void

    .line 97
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 76
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method
