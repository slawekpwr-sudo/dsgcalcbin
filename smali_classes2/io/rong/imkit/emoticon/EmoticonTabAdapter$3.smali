.class Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;
.super Ljava/lang/Object;
.source "EmoticonTabAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/emoticon/EmoticonTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;


# direct methods
.method constructor <init>(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 315
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-static {v0}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->access$400(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 318
    iget-object v2, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-static {v2}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->access$400(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 319
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmoticonTabAdapter$3;->this$0:Lio/rong/imkit/emoticon/EmoticonTabAdapter;

    invoke-static {p1}, Lio/rong/imkit/emoticon/EmoticonTabAdapter;->access$500(Lio/rong/imkit/emoticon/EmoticonTabAdapter;)Landroid/support/v4/view/ViewPager;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
