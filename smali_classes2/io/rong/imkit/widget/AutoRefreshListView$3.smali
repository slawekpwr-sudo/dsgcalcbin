.class synthetic Lio/rong/imkit/widget/AutoRefreshListView$3;
.super Ljava/lang/Object;
.source "AutoRefreshListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/AutoRefreshListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$rong$imkit$widget$AutoRefreshListView$Mode:[I

.field static final synthetic $SwitchMap$io$rong$imkit$widget$AutoRefreshListView$State:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 178
    invoke-static {}, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->values()[Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$Mode:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$Mode:[I

    sget-object v2, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$Mode:[I

    sget-object v3, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {v3}, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    .line 163
    :catch_1
    invoke-static {}, Lio/rong/imkit/widget/AutoRefreshListView$State;->values()[Lio/rong/imkit/widget/AutoRefreshListView$State;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$State:[I

    :try_start_2
    sget-object v2, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$State:[I

    sget-object v3, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    invoke-virtual {v3}, Lio/rong/imkit/widget/AutoRefreshListView$State;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$3;->$SwitchMap$io$rong$imkit$widget$AutoRefreshListView$State:[I

    sget-object v2, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView$State;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
