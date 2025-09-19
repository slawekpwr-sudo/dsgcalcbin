.class Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;
.super Ljava/lang/Object;
.source "UserFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UserFileActivity$2$1;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 206
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->val$item:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/other/FunctionItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x58bfa1a1

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v1, v2, :cond_2

    const v2, 0x2eefaa

    if-eq v1, v2, :cond_1

    const v2, 0x36452d

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "text"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_1

    :cond_2
    const-string v1, "image-text"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const-string v1, "isUserFile"

    const-string v2, "RelationPath"

    const-string v6, "function_bussniss_key"

    const-string v7, "function_id_key"

    if-eqz v0, :cond_5

    if-eq v0, v5, :cond_4

    goto/16 :goto_2

    .line 217
    :cond_4
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    const-class v4, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 219
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->val$item:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v3

    invoke-virtual {v0, v7, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 220
    invoke-virtual {v0, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 221
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$200(Lcom/yanhua/femv2/activity/UserFileActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 222
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$300(Lcom/yanhua/femv2/activity/UserFileActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 223
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/activity/UserFileActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 208
    :cond_5
    new-instance v0, Landroid/content/Intent;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    const-class v5, Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-direct {v0, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 210
    iget-object v4, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->val$item:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v4

    invoke-virtual {v0, v7, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 211
    invoke-virtual {v0, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 212
    iget-object v3, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$200(Lcom/yanhua/femv2/activity/UserFileActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 213
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$300(Lcom/yanhua/femv2/activity/UserFileActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/activity/UserFileActivity;->startActivity(Landroid/content/Intent;)V

    :goto_2
    return-void
.end method
