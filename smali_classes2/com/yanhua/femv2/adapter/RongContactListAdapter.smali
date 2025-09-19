.class public Lcom/yanhua/femv2/adapter/RongContactListAdapter;
.super Landroid/widget/BaseAdapter;
.source "RongContactListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private inflater:Landroid/view/LayoutInflater;

.field private infoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->context:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->infoList:Ljava/util/List;

    .line 35
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private bindItemData(Landroid/view/View;Lcom/yanhua/femv2/model/tech/ContactInfo;)V
    .locals 7

    .line 76
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;

    const v1, 0x7f0e0072

    .line 79
    :try_start_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getAvatarUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 80
    iget-object v2, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->avatarIconView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_0
    const v1, 0x7f0e007b

    .line 81
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getAvatarUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 82
    iget-object v2, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->avatarIconView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 84
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v1

    .line 85
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getAvatarUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v1

    const v2, 0x7f0e005f

    .line 86
    invoke-virtual {v1, v2}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v1

    .line 87
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getType()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 88
    :cond_2
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getAvatarUri()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 87
    :goto_0
    invoke-virtual {v1, v2}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v1

    iget-object v2, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->avatarIconView:Landroid/widget/ImageView;

    .line 89
    invoke-virtual {v1, v2}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 92
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 94
    :goto_1
    iget-object v1, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->nameView:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v1, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->detailIconView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const/4 v2, 0x1

    .line 97
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getType()I

    move-result v3

    const/4 v4, 0x0

    const v5, 0x7f0900b3

    const/16 v6, 0x8

    if-ne v2, v3, :cond_4

    .line 98
    iget-object v2, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->accountView:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 99
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 100
    instance-of p1, v1, Landroid/view/View;

    if-eqz p1, :cond_3

    .line 101
    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 102
    :cond_3
    iget-object p1, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->countView:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getCount()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 104
    :cond_4
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->isShowTitle()Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v3, 0x0

    goto :goto_2

    :cond_5
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 105
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->isShowTitle()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 106
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    :cond_6
    iget-object p1, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->accountView:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 110
    iget-object p1, v0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->accountView:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getAccount()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    instance-of p1, v1, Landroid/view/View;

    if-eqz p1, :cond_7

    .line 112
    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    :goto_3
    return-void
.end method

.method private bindItemView(Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;Landroid/view/View;)V
    .locals 1

    const v0, 0x7f090068

    .line 117
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->avatarIconView:Landroid/widget/ImageView;

    const v0, 0x7f090283

    .line 118
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->nameView:Landroid/widget/TextView;

    const v0, 0x7f090018

    .line 119
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->accountView:Landroid/widget/TextView;

    const v0, 0x7f0901bc

    .line 120
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->detailIconView:Landroid/widget/ImageView;

    const v0, 0x7f0900e5

    .line 121
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->countView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->infoList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->infoList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 62
    new-instance p2, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;-><init>(Lcom/yanhua/femv2/adapter/RongContactListAdapter;)V

    .line 63
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00c8

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 64
    invoke-direct {p0, p2, p3}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->bindItemView(Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;Landroid/view/View;)V

    .line 65
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object p2, p3

    goto :goto_0

    .line 67
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;

    .line 70
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->infoList:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->bindItemData(Landroid/view/View;Lcom/yanhua/femv2/model/tech/ContactInfo;)V

    return-object p2
.end method

.method public resetData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->infoList:Ljava/util/List;

    .line 40
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->notifyDataSetChanged()V

    return-void
.end method
