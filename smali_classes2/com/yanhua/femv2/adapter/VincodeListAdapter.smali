.class public Lcom/yanhua/femv2/adapter/VincodeListAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "VincodeListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 23
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    .line 24
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mObjects:Ljava/util/List;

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

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mObjects:Ljava/util/List;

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
    .locals 12

    if-nez p2, :cond_0

    .line 59
    new-instance p2, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/VincodeListAdapter$1;)V

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    .line 60
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00d7

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 61
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090510

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->vincode_number:Landroid/widget/TextView;

    .line 62
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901f4

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_bsx:Landroid/widget/TextView;

    .line 63
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901f8

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_hcz:Landroid/widget/TextView;

    .line 64
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090200

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_scrq:Landroid/widget/TextView;

    .line 65
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901fc

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_ktlqj:Landroid/widget/TextView;

    .line 66
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090202

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_wktlqj:Landroid/widget/TextView;

    .line 67
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090204

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_xh:Landroid/widget/TextView;

    .line 68
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090206

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_yq:Landroid/widget/TextView;

    .line 69
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901f6

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_fxp:Landroid/widget/TextView;

    .line 70
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901fa

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_js:Landroid/widget/TextView;

    .line 71
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901fe

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_sc:Landroid/widget/TextView;

    .line 73
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901f5

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_bsx_first:Landroid/widget/TextView;

    .line 74
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901f9

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_hcz_first:Landroid/widget/TextView;

    .line 75
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090201

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_scrq_first:Landroid/widget/TextView;

    .line 76
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901fd

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_ktlqj_first:Landroid/widget/TextView;

    .line 77
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090203

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_wktlqj_first:Landroid/widget/TextView;

    .line 78
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090205

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_xh_first:Landroid/widget/TextView;

    .line 79
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f090207

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_yq_first:Landroid/widget/TextView;

    .line 80
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901f7

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_fxp_first:Landroid/widget/TextView;

    .line 81
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901fb

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_js_first:Landroid/widget/TextView;

    .line 82
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    const v0, 0x7f0901ff

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_sc_first:Landroid/widget/TextView;

    .line 84
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    .line 88
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 89
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/json/JSONObject;

    .line 90
    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, ""

    const-string v1, "{"

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "}"

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "\""

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    add-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    .line 114
    invoke-virtual {p3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 115
    array-length v1, p3

    const/16 v2, 0xa

    if-ne v1, v2, :cond_2

    .line 116
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-le v1, v0, :cond_1

    .line 117
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v1, v1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->vincode_number:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 118
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v1, v1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->vincode_number:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    :cond_1
    aget-object p1, p3, v2

    const-string v1, ":"

    .line 122
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 123
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 124
    iget-object v4, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v4, v4, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_bsx_first:Landroid/widget/TextView;

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_bsx:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    aget-object p1, p3, v0

    .line 128
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 129
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 130
    iget-object v4, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v4, v4, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_hcz_first:Landroid/widget/TextView;

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_hcz:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    .line 133
    aget-object p1, p3, p1

    .line 134
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 135
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v0

    invoke-virtual {p1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 136
    iget-object v5, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v5, v5, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_scrq_first:Landroid/widget/TextView;

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_scrq:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x3

    .line 139
    aget-object p1, p3, p1

    .line 140
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {p1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 141
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v6, v0

    invoke-virtual {p1, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 142
    iget-object v6, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v6, v6, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_ktlqj_first:Landroid/widget/TextView;

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_ktlqj:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x4

    .line 145
    aget-object p1, p3, p1

    .line 146
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v6, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {p1, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 147
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v7, v0

    invoke-virtual {p1, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 148
    iget-object v7, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v7, v7, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_wktlqj_first:Landroid/widget/TextView;

    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_wktlqj:Landroid/widget/TextView;

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x5

    .line 151
    aget-object p1, p3, p1

    .line 152
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v7, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {p1, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 153
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v8, v0

    invoke-virtual {p1, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 154
    iget-object v8, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v8, v8, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_xh_first:Landroid/widget/TextView;

    invoke-virtual {v8, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_xh:Landroid/widget/TextView;

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x6

    .line 157
    aget-object p1, p3, p1

    .line 158
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v8, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {p1, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 159
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    add-int/2addr v9, v0

    invoke-virtual {p1, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 160
    iget-object v9, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v9, v9, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_yq_first:Landroid/widget/TextView;

    invoke-virtual {v9, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_yq:Landroid/widget/TextView;

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x7

    .line 163
    aget-object p1, p3, p1

    .line 164
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    add-int/2addr v9, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 165
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v10, v0

    invoke-virtual {p1, v2, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 166
    iget-object v10, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v10, v10, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_fxp_first:Landroid/widget/TextView;

    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_fxp:Landroid/widget/TextView;

    invoke-virtual {p1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x8

    .line 169
    aget-object p1, p3, p1

    .line 170
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v10, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {p1, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 171
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    add-int/2addr v11, v0

    invoke-virtual {p1, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 172
    iget-object v11, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v11, v11, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_js_first:Landroid/widget/TextView;

    invoke-virtual {v11, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_js:Landroid/widget/TextView;

    invoke-virtual {p1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x9

    .line 175
    aget-object p1, p3, p1

    .line 176
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    add-int/2addr p3, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {p1, p3, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    .line 177
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 178
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object v0, v0, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_sc_first:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_sc:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_hcz:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_scrq:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_ktlqj:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_wktlqj:Landroid/widget/TextView;

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_xh:Landroid/widget/TextView;

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_yq:Landroid/widget/TextView;

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_fxp:Landroid/widget/TextView;

    invoke-virtual {p1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 188
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_js:Landroid/widget/TextView;

    invoke-virtual {p1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/VincodeListAdapter$ViewHolder;->item_vincode_sc:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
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

    .line 28
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 29
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/VincodeListAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
