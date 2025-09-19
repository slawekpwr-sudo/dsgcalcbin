.class Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;
.super Ljava/lang/Object;
.source "ShowFunctionActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

.field final synthetic val$ls:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;Ljava/util/List;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->val$ls:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    const v1, 0x7f090197

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 101
    new-instance v1, Lcom/yanhua/femv2/adapter/FunctionAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->val$ls:Ljava/util/List;

    invoke-direct {v1, v2, v3}, Lcom/yanhua/femv2/adapter/FunctionAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 103
    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 104
    new-instance v2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;

    invoke-direct {v2, p0, v1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;-><init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;Lcom/yanhua/femv2/adapter/FunctionAdapter;)V

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
