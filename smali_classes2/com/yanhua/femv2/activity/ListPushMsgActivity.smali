.class public Lcom/yanhua/femv2/activity/ListPushMsgActivity;
.super Landroid/app/Activity;
.source "ListPushMsgActivity.java"


# instance fields
.field private adapter:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

.field private array:Lorg/json/JSONArray;

.field isFirst:Z

.field private pushmsgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field pushmsg_back:Landroid/widget/ImageView;

.field pushmsglistview:Landroid/widget/ListView;

.field private sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsgList:Ljava/util/List;

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->isFirst:Z

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0045

    .line 32
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->setContentView(I)V

    const p1, 0x7f0902e7

    .line 33
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsglistview:Landroid/widget/ListView;

    const p1, 0x7f0902e6

    .line 34
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsg_back:Landroid/widget/ImageView;

    .line 35
    new-instance p1, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->adapter:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    .line 36
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    .line 37
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    const-string v0, "new_function"

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updatepushmsgreadstatebytype(Ljava/lang/String;)I

    .line 38
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsg_back:Landroid/widget/ImageView;

    new-instance v0, Lcom/yanhua/femv2/activity/ListPushMsgActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ListPushMsgActivity$1;-><init>(Lcom/yanhua/femv2/activity/ListPushMsgActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 85
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 9

    .line 47
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 48
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->isFirst:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 49
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v3, "pushmsg"

    const-string v7, "id"

    const-string v8, "DESC"

    invoke-virtual/range {v2 .. v8}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectpushmsg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 52
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 54
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 55
    iget-object v3, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsgList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 57
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->adapter:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsgList:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->setData(Ljava/util/List;)V

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsglistview:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->adapter:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_4

    .line 64
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 65
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v3, "pushmsg"

    const-string v7, "id"

    const-string v8, "DESC"

    invoke-virtual/range {v2 .. v8}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectpushmsg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 69
    :goto_2
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 71
    :try_start_1
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->array:Lorg/json/JSONArray;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 72
    iget-object v3, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsgList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v2

    .line 74
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 78
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->adapter:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->pushmsgList:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->setData(Ljava/util/List;)V

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->adapter:Lcom/yanhua/femv2/adapter/PushMsgListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->notifyDataSetChanged()V

    .line 81
    :goto_4
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->isFirst:Z

    return-void
.end method
