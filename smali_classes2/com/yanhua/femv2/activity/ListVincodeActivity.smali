.class public Lcom/yanhua/femv2/activity/ListVincodeActivity;
.super Landroid/app/Activity;
.source "ListVincodeActivity.java"


# instance fields
.field private adapter:Lcom/yanhua/femv2/adapter/VincodeListAdapter;

.field mContent:Ljava/lang/String;

.field mUrl:Ljava/lang/String;

.field vincode_back:Landroid/widget/ImageView;

.field vincode_listview:Landroid/widget/ListView;

.field private vincode_txturl:Landroid/widget/TextView;

.field private vinvodeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vinvodeList:Ljava/util/List;

    const-string v0, ""

    .line 29
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mContent:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 34
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0065

    .line 35
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListVincodeActivity;->setContentView(I)V

    .line 36
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ListVincodeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "content"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mContent:Ljava/lang/String;

    .line 38
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mContent:Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "url"

    .line 39
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->mUrl:Ljava/lang/String;

    const-string v0, "carsBaseInfos"

    .line 41
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONArray;

    const/4 v0, 0x0

    .line 42
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 43
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 44
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vinvodeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 47
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    const p1, 0x7f09050f

    .line 49
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListVincodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vincode_listview:Landroid/widget/ListView;

    const p1, 0x7f09050e

    .line 50
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListVincodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vincode_back:Landroid/widget/ImageView;

    const p1, 0x7f090511

    .line 51
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ListVincodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vincode_txturl:Landroid/widget/TextView;

    .line 52
    new-instance p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/adapter/VincodeListAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->adapter:Lcom/yanhua/femv2/adapter/VincodeListAdapter;

    .line 53
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->adapter:Lcom/yanhua/femv2/adapter/VincodeListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vinvodeList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->setData(Ljava/util/List;)V

    .line 54
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vincode_listview:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->adapter:Lcom/yanhua/femv2/adapter/VincodeListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vincode_back:Landroid/widget/ImageView;

    new-instance v0, Lcom/yanhua/femv2/activity/ListVincodeActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ListVincodeActivity$1;-><init>(Lcom/yanhua/femv2/activity/ListVincodeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListVincodeActivity;->vincode_txturl:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/activity/ListVincodeActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ListVincodeActivity$2;-><init>(Lcom/yanhua/femv2/activity/ListVincodeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 78
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 74
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
