.class Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;
.super Ljava/lang/Object;
.source "ShowFunctionTextActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$000(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$000(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "isUserFile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$100(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$200(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$100(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$300(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;Lcom/yanhua/femv2/xml/mode/Menual;)Ljava/util/List;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 71
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 72
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
