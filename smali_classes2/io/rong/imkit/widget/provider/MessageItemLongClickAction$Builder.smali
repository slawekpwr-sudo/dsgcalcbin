.class public Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
.super Ljava/lang/Object;
.source "MessageItemLongClickAction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/provider/MessageItemLongClickAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private filter:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;

.field private listener:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;

.field private priority:I

.field private title:Ljava/lang/String;

.field private titleResId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public actionListener(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
    .locals 0

    .line 34
    iput-object p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->listener:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;

    return-object p0
.end method

.method public build()Lio/rong/imkit/widget/provider/MessageItemLongClickAction;
    .locals 7

    .line 61
    new-instance v6, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    iget v1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->titleResId:I

    iget-object v2, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->title:Ljava/lang/String;

    iget-object v3, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->listener:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;

    iget-object v4, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->filter:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;-><init>(ILjava/lang/String;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$1;)V

    .line 63
    iget v0, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->priority:I

    iput v0, v6, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->priority:I

    return-object v6
.end method

.method public priority(I)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
    .locals 0

    .line 56
    iput p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->priority:I

    return-object p0
.end method

.method public showFilter(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
    .locals 0

    .line 45
    iput-object p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->filter:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;

    return-object p0
.end method

.method public title(Ljava/lang/String;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
    .locals 0

    .line 24
    iput-object p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->title:Ljava/lang/String;

    return-object p0
.end method

.method public titleResId(I)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
    .locals 0

    .line 29
    iput p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->titleResId:I

    return-object p0
.end method
