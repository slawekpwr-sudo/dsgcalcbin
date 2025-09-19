.class public abstract Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.super Landroid/widget/BaseAdapter;
.source "BaseArrayAdapter.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field public mInflater:Landroid/view/LayoutInflater;

.field public final mLock:Ljava/lang/Object;

.field public mNotifyOnChange:Z

.field public mObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mNotifyOnChange:Z

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->init(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mNotifyOnChange:Z

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->init(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/Object;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mNotifyOnChange:Z

    .line 44
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->init(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method private init(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mContext:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 139
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 140
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public addAll(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 76
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public varargs addAll([Ljava/lang/Object;)V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-static {v1, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 87
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public clear()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 114
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 115
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public insert(Ljava/lang/Object;I)V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 96
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 97
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public notifyDataSetChanged()V
    .locals 1

    .line 129
    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mNotifyOnChange:Z

    return-void
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 105
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 106
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setNotifyOnChange(Z)V
    .locals 0

    .line 134
    iput-boolean p1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mNotifyOnChange:Z

    return-void
.end method

.method public sort(Ljava/util/List;Ljava/util/Comparator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Comparator<",
            "-",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 119
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;->mObjects:Ljava/util/List;

    invoke-static {v0, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 121
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method
