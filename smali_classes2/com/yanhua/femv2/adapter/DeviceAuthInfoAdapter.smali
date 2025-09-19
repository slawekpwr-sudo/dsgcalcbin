.class public Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;
.super Landroid/widget/BaseAdapter;
.source "DeviceAuthInfoAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field devAuthInfoLs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation
.end field

.field private downloadedColor:Ljava/lang/String;

.field inflater:Landroid/view/LayoutInflater;

.field private undownloadColor:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const-string v0, "#0000ff"

    .line 31
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->downloadedColor:Ljava/lang/String;

    const-string v0, "#ff0000"

    .line 32
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->undownloadColor:Ljava/lang/String;

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->context:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    .line 44
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private setTextColorForAuthText(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 4

    .line 93
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    .line 94
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 95
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 96
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-direct {v0, p2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 97
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v2}, Landroid/text/SpannableString;->length()I

    move-result v1

    const/16 v3, 0x11

    invoke-virtual {v2, v0, p2, v1, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 98
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public addDevAuthInfo(Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;)V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    if-nez v0, :cond_0

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    if-nez p2, :cond_0

    .line 68
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c00c1

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 69
    new-instance p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;-><init>(Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;)V

    .line 70
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v0, 0x7f090497

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->textViewId:Landroid/widget/TextView;

    const v0, 0x7f090498

    .line 72
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->textViewName:Landroid/widget/TextView;

    const v0, 0x7f090494

    .line 73
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->textViewDt:Landroid/widget/TextView;

    const v0, 0x7f09049d

    .line 74
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->TextViewDs:Landroid/widget/TextView;

    goto :goto_0

    .line 76
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;

    .line 78
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;

    .line 79
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->textViewId:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->context:Landroid/content/Context;

    const v2, 0x7f100194

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getFuncId()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->textViewName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->context:Landroid/content/Context;

    const v3, 0x7f100195

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x2

    .line 81
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v6

    if-ne v4, v6, :cond_1

    .line 82
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getFuncNameEn()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getFuncName()Ljava/lang/String;

    move-result-object v4

    :goto_1
    aput-object v4, v3, v5

    .line 80
    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->textViewDt:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->context:Landroid/content/Context;

    const v3, 0x7f10005d

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getAuthTime()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget-object v0, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->TextViewDs:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->context:Landroid/content/Context;

    const v3, 0x7f10012a

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->context:Landroid/content/Context;

    .line 85
    invoke-virtual {p1, v4}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getStatusForStr(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 84
    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object p3, p3, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter$HolderView;->TextViewDs:Landroid/widget/TextView;

    .line 88
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getStatus()I

    move-result p1

    if-ne v2, p1, :cond_2

    iget-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->downloadedColor:Ljava/lang/String;

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->undownloadColor:Ljava/lang/String;

    .line 87
    :goto_2
    invoke-direct {p0, p3, p1}, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->setTextColorForAuthText(Landroid/widget/TextView;Ljava/lang/String;)V

    return-object p2
.end method

.method public setDevAuthInfoLs(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;)V"
        }
    .end annotation

    .line 34
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/DeviceAuthInfoAdapter;->devAuthInfoLs:Ljava/util/List;

    return-void
.end method
