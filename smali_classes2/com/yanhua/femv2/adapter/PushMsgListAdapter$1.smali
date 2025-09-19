.class Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;
.super Ljava/lang/Object;
.source "PushMsgListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

.field final synthetic val$sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

.field final synthetic val$tmpcontent:Ljava/lang/String;

.field final synthetic val$tmptitle:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/PushMsgListAdapter;Ljava/lang/String;Lcom/yanhua/femv2/sqlite/SqliteHelper;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    iput-object p4, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$tmptitle:Ljava/lang/String;

    iput-object p5, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$tmpcontent:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$url:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$tmptitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$tmpcontent:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updatepushmsgreadstate(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 115
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;->val$url:Ljava/lang/String;

    const-string v2, "load_url_key"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "ispushmsg"

    const-string v2, "1"

    .line 116
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
