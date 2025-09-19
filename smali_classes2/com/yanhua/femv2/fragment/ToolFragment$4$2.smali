.class Lcom/yanhua/femv2/fragment/ToolFragment$4$2;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/ToolFragment$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment$4;)V
    .locals 0

    .line 564
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 567
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$4;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$1000(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 568
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/support/MenuManager;->getRootMenu()Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v1

    if-nez v1, :cond_0

    .line 570
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u83b7\u53d6\u6839\u83dc\u5355\u5931\u8d25"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 573
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$4;

    iget-object v2, v2, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$900(Lcom/yanhua/femv2/fragment/ToolFragment;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "RelationPath"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 574
    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/Menual;->getId()J

    move-result-wide v1

    const-string v3, "function_id_key"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/4 v1, 0x1

    const-string v2, "function_bussniss_key"

    .line 575
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 576
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$4;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$1000(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
