.class public Lcom/yanhua/femv2/adapter/FaqAdapter;
.super Landroid/widget/BaseAdapter;
.source "FaqAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private itemList:Lorg/json/JSONArray;


# direct methods
.method public constructor <init>(Lorg/json/JSONArray;Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->itemList:Lorg/json/JSONArray;

    .line 28
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->itemList:Lorg/json/JSONArray;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    .line 44
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->itemList:Lorg/json/JSONArray;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->itemList:Lorg/json/JSONArray;

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception p1

    .line 46
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-eqz p2, :cond_0

    .line 60
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;

    goto :goto_0

    .line 62
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00a2

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 63
    new-instance p3, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;-><init>(Lcom/yanhua/femv2/adapter/FaqAdapter;)V

    const v0, 0x7f0901d7

    .line 64
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;->itemView:Landroid/widget/TextView;

    const v0, 0x7f0901d9

    .line 65
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;->itemUrlView:Landroid/widget/TextView;

    .line 66
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 69
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->itemList:Lorg/json/JSONArray;

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    .line 70
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;->itemView:Landroid/widget/TextView;

    const-string v1, "title"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FaqAdapter$Holder;->itemUrlView:Landroid/widget/TextView;

    const-string v0, "link"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 73
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-object p2
.end method

.method public setItemTitles(Lorg/json/JSONArray;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FaqAdapter;->itemList:Lorg/json/JSONArray;

    .line 33
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FaqAdapter;->notifyDataSetChanged()V

    return-void
.end method
