.class Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;
.super Ljava/lang/Object;
.source "FunctionTextAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

.field final synthetic val$viewHolder:Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->val$viewHolder:Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 76
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->val$viewHolder:Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->access$000(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;Ljava/lang/String;)I

    move-result p1

    .line 77
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 78
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    invoke-static {v1}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->access$100(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/HelpDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 79
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getHelp()Ljava/lang/String;

    move-result-object p1

    const-string v1, "HELPTXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->RelationPath:Ljava/lang/String;

    const-string v1, "RelationPath"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->title:Ljava/lang/String;

    const-string v1, "title"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FunctionTextAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/FunctionTextAdapter;

    invoke-static {p1}, Lcom/yanhua/femv2/adapter/FunctionTextAdapter;->access$100(Lcom/yanhua/femv2/adapter/FunctionTextAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
