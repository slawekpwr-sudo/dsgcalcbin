.class public Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;
.super Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
.source "UpdateResDlg.java"


# instance fields
.field private mResInfo:Lcom/yanhua/femv2/support/UpdateCheckResInfo;

.field private mSize:J

.field private mVersionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;",
            ">;"
        }
    .end annotation
.end field

.field private mlistVers:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)[Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mlistVers:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)Ljava/util/List;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mVersionList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mSize:J

    return-wide v0
.end method


# virtual methods
.method public SetVersion(Ljava/util/List;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;
    .locals 6

    .line 124
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 125
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 126
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    iget-object v3, v3, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    aput-object v3, v0, v2

    .line 127
    aget-object v3, v0, v2

    aget-object v4, v0, v2

    const/16 v5, 0x2f

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 128
    aget-object v3, v0, v2

    aget-object v4, v0, v2

    const-string v5, ".zip"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 129
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\t\u65e0\u63cf\u8ff0(No description)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 132
    :cond_0
    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mlistVers:[Ljava/lang/String;

    .line 133
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mVersionList:Ljava/util/List;

    return-object p0
.end method

.method protected init(Landroid/content/Context;)V
    .locals 2

    .line 51
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->init(Landroid/content/Context;)V

    .line 53
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c005c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0904ac

    .line 54
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mTitleView:Landroid/widget/TextView;

    const v0, 0x7f0904a5

    .line 55
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mMsgView:Landroid/widget/TextView;

    const v0, 0x7f090292

    .line 56
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 57
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090287

    .line 63
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 64
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901d2

    .line 70
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 71
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setContentView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 90
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setCancelable(Z)V

    const/16 p1, 0x10

    .line 91
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mType:I

    const-wide/16 v0, 0x0

    .line 92
    iput-wide v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mId:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 45
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public setBtnTitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;
    .locals 3

    const v0, 0x7f090292

    .line 111
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f090287

    .line 112
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0901d2

    .line 113
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v1, :cond_1

    .line 117
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v2, :cond_2

    .line 119
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-object p0
.end method

.method public bridge synthetic setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    move-result-object p1

    return-object p1
.end method

.method public setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;
    .locals 1

    .line 105
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mMessage:Ljava/lang/String;

    .line 106
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mMsgView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public setSize(J)J
    .locals 0

    .line 139
    iput-wide p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mSize:J

    return-wide p1
.end method

.method public bridge synthetic setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    move-result-object p1

    return-object p1
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;
    .locals 1

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mTitle:Ljava/lang/String;

    .line 100
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mTitleView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 101
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mTitleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public setVersionList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;",
            ">;)V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->mVersionList:Ljava/util/List;

    return-void
.end method
