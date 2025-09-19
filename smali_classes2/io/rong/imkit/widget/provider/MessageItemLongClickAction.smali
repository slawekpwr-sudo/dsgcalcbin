.class public Lio/rong/imkit/widget/provider/MessageItemLongClickAction;
.super Ljava/lang/Object;
.source "MessageItemLongClickAction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;,
        Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;,
        Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;
    }
.end annotation


# instance fields
.field public filter:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;

.field public listener:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;

.field public priority:I

.field private title:Ljava/lang/String;

.field private titleResId:I


# direct methods
.method private constructor <init>(ILjava/lang/String;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->titleResId:I

    .line 70
    iput-object p2, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->title:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->listener:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;

    .line 72
    iput-object p4, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->filter:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/String;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$1;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;-><init>(ILjava/lang/String;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 108
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 110
    :cond_1
    check-cast p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    .line 112
    iget v2, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->titleResId:I

    iget v3, p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->titleResId:I

    if-eq v2, v3, :cond_2

    return v1

    .line 113
    :cond_2
    iget-object v2, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->title:Ljava/lang/String;

    iget-object p1, p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->title:Ljava/lang/String;

    if-eqz v2, :cond_3

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_3
    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_5
    :goto_1
    return v1
.end method

.method public filter(Lio/rong/imkit/model/UIMessage;)Z
    .locals 1

    .line 89
    iget-object v0, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->filter:Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;->filter(Lio/rong/imkit/model/UIMessage;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public getTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 82
    iget v0, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->titleResId:I

    if-lez v0, :cond_0

    .line 83
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->titleResId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 85
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->title:Ljava/lang/String;

    return-object p1
.end method

.method public hashCode()I
    .locals 2

    .line 118
    iget-object v0, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->title:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    .line 119
    iget v1, p0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->titleResId:I

    add-int/2addr v0, v1

    return v0
.end method
