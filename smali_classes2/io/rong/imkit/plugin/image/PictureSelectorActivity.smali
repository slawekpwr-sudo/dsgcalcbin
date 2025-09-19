.class public Lio/rong/imkit/plugin/image/PictureSelectorActivity;
.super Lio/rong/imkit/RongBaseNoActionbarActivity;
.source "PictureSelectorActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;,
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;,
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;,
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;,
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;,
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;,
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;
    }
.end annotation


# static fields
.field public static final REQUEST_CAMERA:I = 0x1

.field public static final REQUEST_CODE_ASK_PERMISSIONS:I = 0x64

.field public static final REQUEST_PREVIEW:I


# instance fields
.field private mAllItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;",
            ">;"
        }
    .end annotation
.end field

.field private mBtnBack:Landroid/widget/ImageButton;

.field private mBtnSend:Landroid/widget/Button;

.field private mCatalogList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCatalogListView:Landroid/widget/ListView;

.field private mCatalogView:Landroid/view/View;

.field private mCurrentCatalog:Ljava/lang/String;

.field private mGridView:Landroid/widget/GridView;

.field private mItemMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

.field private mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

.field private mSendOrigin:Z

.field private mTakePictureUri:Landroid/net/Uri;

.field private perHeight:I

.field private perWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;-><init>()V

    const-string v0, ""

    .line 70
    iput-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCurrentCatalog:Ljava/lang/String;

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mSendOrigin:Z

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCurrentCatalog:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Lio/rong/imkit/plugin/image/PictureSelectorActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCurrentCatalog:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mAllItemList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;Ljava/lang/String;I)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getItemAt(Ljava/lang/String;I)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I
    .locals 0

    .line 53
    iget p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->perWidth:I

    return p0
.end method

.method static synthetic access$1300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I
    .locals 0

    .line 53
    iget p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->perHeight:I

    return p0
.end method

.method static synthetic access$1400(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I
    .locals 0

    .line 53
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getTotalSelectedNum()I

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->updateToolbar()V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mSendOrigin:Z

    return p0
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/view/View;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/widget/ListView;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$800(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/widget/GridView;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mGridView:Landroid/widget/GridView;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->updatePictureItems()V

    return-void
.end method

.method private findByUri(Ljava/lang/String;)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
    .locals 4

    .line 441
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 442
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    .line 443
    iget-object v3, v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private getItemAt(I)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
    .locals 4

    .line 415
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 416
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    if-ne v1, p1, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private getItemAt(Ljava/lang/String;I)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
    .locals 3

    .line 427
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x0

    .line 431
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    if-ne v0, p2, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method private getTotalSelectedNum()I
    .locals 4

    .line 386
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 387
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    .line 388
    iget-boolean v3, v3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private initView()V
    .locals 3

    .line 113
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->updatePictureItems()V

    .line 115
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mGridView:Landroid/widget/GridView;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 116
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mGridView:Landroid/widget/GridView;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 147
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$3;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$3;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->setEnabled(Z)V

    .line 167
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_normal:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->setTextColor(I)V

    .line 168
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$4;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$4;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogView:Landroid/view/View;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$6;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$6;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 203
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogListView:Landroid/widget/ListView;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 204
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogListView:Landroid/widget/ListView;

    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const-string v0, "window"

    .line 227
    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    iput v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->perWidth:I

    .line 228
    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x5

    iput v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->perHeight:I

    return-void
.end method

.method private updatePictureItems()V
    .locals 8

    const-string v0, "_data"

    const-string v1, "date_added"

    .line 335
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    .line 337
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v7, "datetaken DESC"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 340
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mAllItemList:Ljava/util/List;

    .line 341
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogList:Ljava/util/List;

    .line 342
    new-instance v1, Landroid/support/v4/util/ArrayMap;

    invoke-direct {v1}, Landroid/support/v4/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    if-eqz v0, :cond_8

    .line 344
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 346
    :cond_0
    new-instance v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    invoke-direct {v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;-><init>()V

    const/4 v2, 0x0

    .line 347
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    .line 348
    iget-object v2, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    .line 351
    :cond_1
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 352
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_2

    goto :goto_1

    .line 356
    :cond_2
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mAllItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    iget-object v2, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v4, -0x1

    if-ne v2, v4, :cond_3

    goto :goto_1

    :cond_3
    if-nez v2, :cond_4

    goto :goto_0

    .line 365
    :cond_4
    iget-object v4, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    add-int/lit8 v5, v2, -0x1

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v3

    .line 366
    iget-object v4, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 370
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 371
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 373
    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 374
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 375
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mItemMap:Ljava/util/Map;

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogList:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 378
    :cond_6
    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 380
    :cond_7
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_8
    return-void
.end method

.method private updateToolbar()V
    .locals 7

    .line 397
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getTotalSelectedNum()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 399
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 400
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_disable:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 401
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    sget v2, Lio/rong/imkit/R$string;->rc_picsel_toolbar_send:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    .line 402
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->setEnabled(Z)V

    .line 403
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    sget v1, Lio/rong/imkit/R$string;->rc_picsel_toolbar_preview:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->setText(I)V

    goto :goto_0

    :cond_0
    const/16 v2, 0x9

    if-gt v0, v2, :cond_1

    .line 405
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 406
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$color;->rc_picsel_toolbar_send_text_normal:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 407
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$string;->rc_picsel_toolbar_send_num:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 408
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    invoke-virtual {v2, v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->setEnabled(Z)V

    .line 409
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$string;->rc_picsel_toolbar_preview_num:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v1

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->setText(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 234
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x0

    const/16 v1, 0x64

    if-ne p1, v1, :cond_1

    .line 236
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 237
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->initView()V

    goto :goto_0

    .line 239
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$string;->rc_permission_grant_needed:I

    invoke-virtual {p0, v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 240
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->finish()V

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x1

    if-ne p2, v1, :cond_3

    const/4 p1, -0x1

    .line 246
    invoke-virtual {p0, p1, p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->setResult(ILandroid/content/Intent;)V

    .line 247
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->finish()V

    return-void

    :cond_3
    if-eqz p1, :cond_6

    if-eq p1, v1, :cond_4

    goto/16 :goto_2

    .line 269
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mTakePictureUri:Landroid/net/Uri;

    if-nez p1, :cond_5

    goto/16 :goto_2

    .line 272
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    .line 273
    new-instance p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    invoke-direct {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;-><init>()V

    .line 274
    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mTakePictureUri:Landroid/net/Uri;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    .line 275
    sget-object p2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 276
    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    .line 278
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 279
    invoke-virtual {p0, p2, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    new-array p2, v1, [Ljava/lang/String;

    .line 281
    iget-object p3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mTakePictureUri:Landroid/net/Uri;

    invoke-virtual {p3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    aput-object p3, p2, v0

    new-instance p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$8;

    invoke-direct {p3, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$8;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-static {p0, p2, p1, p3}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    goto :goto_2

    :cond_6
    const-string p1, "sendOrigin"

    .line 253
    invoke-virtual {p3, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mSendOrigin:Z

    .line 254
    sget-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    if-nez p1, :cond_7

    return-void

    .line 257
    :cond_7
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    .line 258
    iget-object p3, p2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    invoke-direct {p0, p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findByUri(Ljava/lang/String;)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    move-result-object p3

    if-eqz p3, :cond_8

    .line 260
    iget-boolean p2, p2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    iput-boolean p2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    goto :goto_1

    .line 263
    :cond_9
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mGridView:Landroid/widget/GridView;

    invoke-virtual {p1}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->notifyDataSetChanged()V

    .line 264
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogListView:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->notifyDataSetChanged()V

    .line 265
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->updateToolbar()V

    :goto_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x1

    .line 79
    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->requestWindowFeature(I)Z

    .line 80
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 81
    sget p1, Lio/rong/imkit/R$layout;->rc_picsel_activity:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->setContentView(I)V

    .line 83
    sget p1, Lio/rong/imkit/R$id;->gridlist:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridView;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mGridView:Landroid/widget/GridView;

    .line 84
    sget p1, Lio/rong/imkit/R$id;->back:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnBack:Landroid/widget/ImageButton;

    .line 85
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnBack:Landroid/widget/ImageButton;

    new-instance v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$1;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    sget p1, Lio/rong/imkit/R$id;->send:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mBtnSend:Landroid/widget/Button;

    .line 93
    sget p1, Lio/rong/imkit/R$id;->pic_type:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    .line 94
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    invoke-virtual {p1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->init(Landroid/app/Activity;)V

    .line 95
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPicType:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->setEnabled(Z)V

    .line 97
    sget p1, Lio/rong/imkit/R$id;->preview:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    .line 98
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    invoke-virtual {p1, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->init(Landroid/app/Activity;)V

    .line 99
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mPreviewBtn:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PreviewBtn;->setEnabled(Z)V

    .line 100
    sget p1, Lio/rong/imkit/R$id;->catalog_window:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogView:Landroid/view/View;

    .line 101
    sget p1, Lio/rong/imkit/R$id;->catalog_listview:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogListView:Landroid/widget/ListView;

    const-string p1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 103
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 104
    invoke-static {p0, p1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x64

    .line 105
    invoke-static {p0, p1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)Z

    return-void

    .line 109
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 871
    sput-object v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    .line 872
    sput-object v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    .line 873
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 296
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 297
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mCatalogView:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x1

    return p1

    .line 301
    :cond_0
    invoke-super {p0, p1, p2}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    .line 846
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 831
    aget p3, p3, p1

    const-string v0, "android.permission.CAMERA"

    if-nez p3, :cond_2

    .line 833
    aget-object p3, p2, p1

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 834
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->initView()V

    goto :goto_0

    .line 835
    :cond_1
    aget-object p1, p2, p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 836
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->requestCamera()V

    goto :goto_0

    .line 838
    :cond_2
    aget-object p2, p2, p1

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 839
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_permission_grant_needed:I

    invoke-virtual {p0, p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 841
    :cond_3
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_permission_grant_needed:I

    invoke-virtual {p0, p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 842
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->finish()V

    :cond_4
    :goto_0
    return-void
.end method

.method protected requestCamera()V
    .locals 6

    .line 305
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 307
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 308
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 309
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 310
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->mTakePictureUri:Landroid/net/Uri;

    .line 312
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v3, 0x10000

    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 314
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-gtz v3, :cond_1

    .line 315
    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_voip_cpu_error:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 320
    :cond_1
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lio/rong/imkit/R$string;->rc_authorities_fileprovider:I

    invoke-virtual {p0, v4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3, v2}, Landroid/support/v4/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 326
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const/4 v5, 0x2

    .line 327
    invoke-virtual {p0, v3, v2, v5}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 328
    invoke-virtual {p0, v3, v2, v4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_0

    :cond_2
    const-string v1, "output"

    .line 330
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 331
    invoke-virtual {p0, v0, v4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :catch_0
    move-exception v0

    .line 322
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 323
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Please check IMKit Manifest FileProvider config."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
