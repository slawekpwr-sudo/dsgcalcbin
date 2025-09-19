.class Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;
.super Ljava/lang/Object;
.source "ShowFunctionTextActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

.field final synthetic val$ls:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;Ljava/util/List;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->val$ls:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    new-instance v2, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->val$ls:Ljava/util/List;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iget-object v5, v5, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    iget-object v5, v5, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->title:Ljava/lang/String;

    iget-object v6, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iget-object v6, v6, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-static {v6}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$500(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$402(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;Lcom/yanhua/femv2/adapter/FunctionTextAdapter;)Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    .line 77
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;->access$400(Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;)Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
