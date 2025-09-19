.class public Lio/rong/imkit/widget/AutoRefreshListView;
.super Landroid/widget/ListView;
.source "AutoRefreshListView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;,
        Lio/rong/imkit/widget/AutoRefreshListView$Mode;,
        Lio/rong/imkit/widget/AutoRefreshListView$State;
    }
.end annotation


# instance fields
.field private currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

.field private isBeingDragged:Z

.field private mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

.field private offsetY:I

.field private refreshFooter:Landroid/view/ViewGroup;

.field private refreshHeader:Landroid/view/ViewGroup;

.field private refreshListener:Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;

.field private refreshableEnd:Z

.field private refreshableStart:Z

.field private scrollListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/AbsListView$OnScrollListener;",
            ">;"
        }
    .end annotation
.end field

.field private startY:I

.field private state:Lio/rong/imkit/widget/AutoRefreshListView$State;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 51
    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->scrollListeners:Ljava/util/List;

    .line 38
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 39
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    .line 40
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    .line 43
    iput-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableEnd:Z

    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    .line 236
    iput v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->startY:I

    .line 52
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 36
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->scrollListeners:Ljava/util/List;

    .line 38
    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 39
    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    .line 40
    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 p2, 0x1

    .line 42
    iput-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    .line 43
    iput-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableEnd:Z

    const/4 p2, 0x0

    .line 235
    iput-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    .line 236
    iput p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->startY:I

    .line 57
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->scrollListeners:Ljava/util/List;

    .line 38
    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 39
    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    .line 40
    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 p2, 0x1

    .line 42
    iput-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    .line 43
    iput-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableEnd:Z

    const/4 p2, 0x0

    .line 235
    iput-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    .line 236
    iput p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->startY:I

    .line 62
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/widget/AutoRefreshListView;)Ljava/util/List;
    .locals 0

    .line 16
    iget-object p0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->scrollListeners:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/widget/AutoRefreshListView;)Lio/rong/imkit/widget/AutoRefreshListView$State;
    .locals 0

    .line 16
    iget-object p0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/widget/AutoRefreshListView;ZZ)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefresh(ZZ)V

    return-void
.end method

.method private addRefreshView(Landroid/content/Context;)V
    .locals 3

    .line 110
    sget v0, Lio/rong/imkit/R$layout;->rc_refresh_list_view:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshHeader:Landroid/view/ViewGroup;

    .line 111
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshHeader:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 112
    sget v0, Lio/rong/imkit/R$layout;->rc_refresh_list_view:I

    invoke-static {p1, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshFooter:Landroid/view/ViewGroup;

    .line 113
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshFooter:Landroid/view/ViewGroup;

    invoke-virtual {p0, p1, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->addFooterView(Landroid/view/View;Ljava/lang/Object;Z)V

    return-void
.end method

.method private getRefreshView()Landroid/view/ViewGroup;
    .locals 2

    .line 178
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$Mode:[I

    iget-object v1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 183
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshHeader:Landroid/view/ViewGroup;

    return-object v0

    .line 180
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshFooter:Landroid/view/ViewGroup;

    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->addRefreshView(Landroid/content/Context;)V

    .line 90
    new-instance p1, Lio/rong/imkit/widget/AutoRefreshListView$1;

    invoke-direct {p1, p0}, Lio/rong/imkit/widget/AutoRefreshListView$1;-><init>(Lio/rong/imkit/widget/AutoRefreshListView;)V

    invoke-super {p0, p1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 104
    invoke-direct {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->initRefreshListener()V

    .line 106
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    return-void
.end method

.method private initRefreshListener()V
    .locals 1

    .line 117
    new-instance v0, Lio/rong/imkit/widget/AutoRefreshListView$2;

    invoke-direct {v0, p0}, Lio/rong/imkit/widget/AutoRefreshListView$2;-><init>(Lio/rong/imkit/widget/AutoRefreshListView;)V

    .line 139
    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->addOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method private onRefresh(ZZ)V
    .locals 1

    .line 143
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshListener:Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;

    if-eqz v0, :cond_3

    .line 144
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iput v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->offsetY:I

    :cond_0
    if-eqz p1, :cond_1

    .line 149
    iget-boolean p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    if-eq p1, v0, :cond_1

    .line 150
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    .line 151
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 152
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshListener:Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;

    invoke-interface {p1}, Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;->onRefreshFromStart()V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 153
    iget-boolean p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableEnd:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    if-eq p1, p2, :cond_2

    .line 154
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    .line 155
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 156
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshListener:Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;

    invoke-interface {p1}, Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;->onRefreshFromEnd()V

    .line 158
    :cond_2
    :goto_0
    invoke-direct {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->updateRefreshView()V

    :cond_3
    return-void
.end method

.method private onTouchBegin(Landroid/view/MotionEvent;)V
    .locals 2

    .line 265
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 266
    iget-boolean v1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v1

    if-gt v0, v1, :cond_0

    iget-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 267
    iput-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    .line 268
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->startY:I

    :cond_0
    return-void
.end method

.method private onTouchEnd()V
    .locals 2

    .line 286
    iget-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 287
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshHeader:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 290
    :cond_0
    iput-boolean v1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    return-void
.end method

.method private onTouchEventInternal(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 249
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 254
    :cond_0
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->onTouchMove(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 258
    :cond_1
    invoke-direct {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->onTouchEnd()V

    goto :goto_0

    .line 251
    :cond_2
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->onTouchBegin(Landroid/view/MotionEvent;)V

    .line 261
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/ListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method private onTouchMove(Landroid/view/MotionEvent;)V
    .locals 2

    .line 274
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->onTouchBegin(Landroid/view/MotionEvent;)V

    .line 275
    iget-boolean v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->isBeingDragged:Z

    if-nez v0, :cond_0

    return-void

    .line 280
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->startY:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    float-to-int p1, p1

    const/4 v0, 0x0

    .line 281
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    .line 282
    iget-object v1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshHeader:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0, p1, v0, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    return-void
.end method

.method private resetRefreshView(II)V
    .locals 5

    .line 217
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_3

    .line 221
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v0

    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFooterViewsCount()I

    move-result v4

    add-int/2addr v1, v4

    if-ne v0, v1, :cond_1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 222
    :goto_0
    iput-boolean v2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    goto :goto_3

    :cond_1
    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 224
    :goto_1
    iput-boolean v2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    goto :goto_3

    :cond_3
    if-lez p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    .line 227
    :goto_2
    iput-boolean v2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableEnd:Z

    .line 229
    :goto_3
    invoke-direct {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->updateRefreshView()V

    return-void
.end method

.method private updateRefreshView()V
    .locals 4

    .line 163
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$State:[I

    iget-object v1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/16 v3, 0x8

    if-ne v0, v1, :cond_1

    .line 169
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshHeader:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 171
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshFooter:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 165
    :cond_2
    invoke-direct {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getRefreshView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public addOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->scrollListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getRefreshState()Lio/rong/imkit/widget/AutoRefreshListView$State;
    .locals 1

    .line 193
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    return-object v0
.end method

.method public onRefreshComplete()V
    .locals 1

    .line 212
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 213
    invoke-direct {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->updateRefreshView()V

    return-void
.end method

.method public onRefreshComplete(IIZ)V
    .locals 1

    .line 200
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 201
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/AutoRefreshListView;->resetRefreshView(II)V

    if-nez p3, :cond_0

    return-void

    .line 206
    :cond_0
    iget-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    sget-object p3, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    if-ne p2, p3, :cond_2

    .line 207
    invoke-virtual {p0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result p2

    add-int/2addr p1, p2

    iget-boolean p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshableStart:Z

    if-eqz p2, :cond_1

    iget p2, p0, Lio/rong/imkit/widget/AutoRefreshListView;->offsetY:I

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelectionFromTop(II)V

    :cond_2
    return-void
.end method

.method public onRefreshStart(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V
    .locals 1

    .line 188
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    iput-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->state:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 189
    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->currentMode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 241
    :try_start_0
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->onTouchEventInternal(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 243
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public removeOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lio/rong/imkit/widget/AutoRefreshListView;->scrollListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setMode(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->mode:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    return-void
.end method

.method public setOnRefreshListener(Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView;->refreshListener:Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;

    return-void
.end method

.method public setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .locals 1

    .line 76
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Use addOnScrollListener instead!"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
