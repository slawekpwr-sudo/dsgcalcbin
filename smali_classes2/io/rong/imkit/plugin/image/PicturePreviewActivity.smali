.class public Lio/rong/imkit/plugin/image/PicturePreviewActivity;
.super Lio/rong/imkit/RongBaseNoActionbarActivity;
.source "PicturePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;,
        Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;
    }
.end annotation


# static fields
.field public static final RESULT_SEND:I = 0x1


# instance fields
.field private mBtnBack:Landroid/widget/ImageButton;

.field private mBtnSend:Landroid/widget/Button;

.field private mCurrentIndex:I

.field private mFullScreen:Z

.field private mIndexTotal:Landroid/widget/TextView;

.field private mItemList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;",
            ">;"
        }
    .end annotation
.end field

.field private mItemSelectedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectBox:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

.field private mToolbarBottom:Landroid/view/View;

.field private mToolbarTop:Landroid/view/View;

.field private mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

.field private mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

.field private mWholeView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/view/View;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarTop:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1100(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/view/View;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarBottom:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)I
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getTotalSelectedNum()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mSelectBox:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)I
    .locals 0

    .line 37
    iget p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mCurrentIndex:I

    return p0
.end method

.method static synthetic access$502(Lio/rong/imkit/plugin/image/PicturePreviewActivity;I)I
    .locals 0

    .line 37
    iput p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mCurrentIndex:I

    return p1
.end method

.method static synthetic access$600(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->updateToolbar()V

    return-void
.end method

.method static synthetic access$800(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/widget/TextView;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mIndexTotal:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mFullScreen:Z

    return p0
.end method

.method static synthetic access$902(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mFullScreen:Z

    return p1
.end method

.method public static getSmartBarHeight(Landroid/content/Context;)I
    .locals 3

    :try_start_0
    const-string v0, "com.android.internal.R$dimen"

    .line 273
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 274
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "mz_action_button_min_height"

    .line 275
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 276
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 277
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 279
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return p0
.end method

.method private getTotalSelectedNum()I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 209
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 210
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-boolean v2, v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 215
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v1, v0

    :cond_2
    return v1
.end method

.method private getTotalSelectedSize()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 222
    :goto_0
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const-wide/16 v4, 0x400

    if-ge v1, v3, :cond_1

    .line 223
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-boolean v3, v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz v3, :cond_0

    .line 224
    new-instance v3, Ljava/io/File;

    iget-object v6, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v6, v6, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    invoke-direct {v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    div-long/2addr v6, v4

    long-to-float v3, v6

    add-float/2addr v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 229
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    .line 230
    :goto_1
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 231
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-boolean v3, v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz v3, :cond_2

    .line 232
    new-instance v3, Ljava/io/File;

    iget-object v6, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v6, v6, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    invoke-direct {v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 233
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    div-long/2addr v6, v4

    long-to-float v3, v6

    add-float/2addr v2, v3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/high16 v1, 0x44800000    # 1024.0f

    const/4 v3, 0x1

    cmpg-float v4, v2, v1

    if-gez v4, :cond_4

    new-array v1, v3, [Ljava/lang/Object;

    .line 239
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v0, "%.0fK"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    new-array v3, v3, [Ljava/lang/Object;

    div-float/2addr v2, v1

    .line 241
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v0

    const-string v0, "%.1fM"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method private initView()V
    .locals 4

    .line 178
    sget v0, Lio/rong/imkit/R$id;->toolbar_top:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarTop:Landroid/view/View;

    .line 179
    sget v0, Lio/rong/imkit/R$id;->index_total:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mIndexTotal:Landroid/widget/TextView;

    .line 180
    sget v0, Lio/rong/imkit/R$id;->back:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnBack:Landroid/widget/ImageButton;

    .line 181
    sget v0, Lio/rong/imkit/R$id;->send:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    .line 183
    sget v0, Lio/rong/imkit/R$id;->whole_layout:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mWholeView:Landroid/view/View;

    .line 184
    sget v0, Lio/rong/imkit/R$id;->viewpager:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/plugin/image/HackyViewPager;

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    .line 186
    sget v0, Lio/rong/imkit/R$id;->toolbar_bottom:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarBottom:Landroid/view/View;

    .line 187
    new-instance v0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    sget v1, Lio/rong/imkit/R$id;->origin_check:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$drawable;->rc_origin_check_nor:I

    sget v3, Lio/rong/imkit/R$drawable;->rc_origin_check_sel:I

    invoke-direct {v0, p0, v1, v2, v3}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Landroid/view/View;II)V

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    .line 188
    new-instance v0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    sget v1, Lio/rong/imkit/R$id;->select_check:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$drawable;->rc_select_check_nor:I

    sget v3, Lio/rong/imkit/R$drawable;->rc_select_check_sel:I

    invoke-direct {v0, p0, v1, v2, v3}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Landroid/view/View;II)V

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mSelectBox:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    return-void
.end method

.method private updateToolbar()V
    .locals 6

    .line 247
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getTotalSelectedNum()I

    move-result v0

    .line 248
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    if-nez v0, :cond_0

    .line 249
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_picsel_toolbar_send:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 250
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    sget v1, Lio/rong/imkit/R$string;->rc_picprev_origin:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setText(I)V

    .line 251
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 252
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_disable:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 257
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    sget v1, Lio/rong/imkit/R$string;->rc_picsel_toolbar_send:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 258
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    sget v1, Lio/rong/imkit/R$string;->rc_picprev_origin:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setText(I)V

    .line 259
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    invoke-virtual {v0, v3}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setChecked(Z)V

    .line 260
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 261
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_disable:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_0

    :cond_1
    const/16 v1, 0x9

    if-gt v0, v1, :cond_2

    .line 263
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 264
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_normal:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 265
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$string;->rc_picsel_toolbar_send_num:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v3

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 266
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v4, Lio/rong/imkit/R$string;->rc_picprev_origin_size:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getTotalSelectedSize()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 58
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 59
    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->requestWindowFeature(I)Z

    .line 60
    sget v0, Lio/rong/imkit/R$layout;->rc_picprev_activity:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->setContentView(I)V

    .line 62
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->initView()V

    .line 64
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "sendOrigin"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setChecked(Z)V

    .line 65
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "index"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mCurrentIndex:I

    .line 66
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 67
    sget-object v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    .line 68
    sget-object v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemSelectedList:Ljava/util/ArrayList;

    .line 70
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mIndexTotal:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mCurrentIndex:I

    add-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    iget-object v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, p1

    const-string v3, "%d/%d"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_1

    .line 73
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mWholeView:Landroid/view/View;

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 74
    invoke-static {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getSmartBarHeight(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_1

    .line 76
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarBottom:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 77
    invoke-virtual {v1, v2, v2, v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 78
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarBottom:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    :cond_1
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2

    .line 85
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 88
    :goto_0
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarTop:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-virtual {v1, v2, v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 90
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mToolbarTop:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnBack:Landroid/widget/ImageButton;

    new-instance v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$1;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mBtnSend:Landroid/widget/Button;

    new-instance v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$2;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$2;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    sget v1, Lio/rong/imkit/R$string;->rc_picprev_origin:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setText(I)V

    .line 127
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    new-instance v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mSelectBox:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    sget v1, Lio/rong/imkit/R$string;->rc_picprev_select:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setText(I)V

    .line 139
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mSelectBox:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mItemList:Ljava/util/ArrayList;

    iget v2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mCurrentIndex:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-boolean v1, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setChecked(Z)V

    .line 140
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mSelectBox:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    new-instance v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$4;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$4;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    new-instance v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Lio/rong/imkit/plugin/image/PicturePreviewActivity$1;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/HackyViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 155
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    iget v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mCurrentIndex:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/HackyViewPager;->setCurrentItem(I)V

    .line 156
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/image/HackyViewPager;->setOffscreenPageLimit(I)V

    .line 157
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mViewPager:Lio/rong/imkit/plugin/image/HackyViewPager;

    new-instance v0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/HackyViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 174
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->updateToolbar()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 200
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 201
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->mUseOrigin:Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    invoke-virtual {v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->getChecked()Z

    move-result v1

    const-string v2, "sendOrigin"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 v1, -0x1

    .line 202
    invoke-virtual {p0, v1, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->setResult(ILandroid/content/Intent;)V

    .line 204
    :cond_0
    invoke-super {p0, p1, p2}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 0

    .line 194
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onResume()V

    return-void
.end method
