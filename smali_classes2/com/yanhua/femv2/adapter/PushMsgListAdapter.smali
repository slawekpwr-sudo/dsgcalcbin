.class public Lcom/yanhua/femv2/adapter/PushMsgListAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "PushMsgListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const-string p3, ""

    if-nez p2, :cond_0

    .line 70
    new-instance p2, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;)V

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    .line 71
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00d6

    invoke-virtual {p2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    const v1, 0x7f0904a7

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    .line 73
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    const v1, 0x7f0900da

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->content:Landroid/widget/TextView;

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    const v1, 0x7f0903cb

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->red_point:Landroid/view/View;

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    .line 79
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 80
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    .line 81
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    :try_start_0
    const-string v0, "pushmsg_title"

    .line 87
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3

    :try_start_1
    const-string v1, "pushmsg_content"

    .line 88
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    :try_start_2
    const-string v2, "pushmsg_url"

    .line 89
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    const-string v3, "pushmsg_read"

    .line 90
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    move-object v2, p3

    goto :goto_2

    :catch_2
    move-exception p1

    move-object v1, p3

    goto :goto_1

    :catch_3
    move-exception p1

    move-object v0, p3

    move-object v1, v0

    :goto_1
    move-object v2, v1

    .line 92
    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    move-object p1, p3

    :goto_3
    move-object v5, v0

    move-object v6, v1

    move-object v3, v2

    .line 95
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {p3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    const/4 v0, 0x4

    if-nez p3, :cond_2

    const-string p3, "1"

    .line 100
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 101
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->red_point:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_1
    const-string p3, "0"

    .line 102
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 103
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->red_point:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 106
    :cond_2
    invoke-virtual {v4, v5, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updatepushmsgreadstate(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$ViewHolder;->red_point:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 109
    :cond_3
    :goto_4
    new-instance p1, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;

    move-object v1, p1

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/adapter/PushMsgListAdapter$1;-><init>(Lcom/yanhua/femv2/adapter/PushMsgListAdapter;Ljava/lang/String;Lcom/yanhua/femv2/sqlite/SqliteHelper;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/PushMsgListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
