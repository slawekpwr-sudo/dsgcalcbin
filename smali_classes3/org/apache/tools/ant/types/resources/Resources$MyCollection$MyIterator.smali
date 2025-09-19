.class Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;
.super Ljava/lang/Object;
.source "Resources.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/Resources$MyCollection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyIterator"
.end annotation


# instance fields
.field private rci:Ljava/util/Iterator;

.field private ri:Ljava/util/Iterator;

.field private final synthetic this$1:Lorg/apache/tools/ant/types/resources/Resources$MyCollection;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/types/resources/Resources$MyCollection;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->this$1:Lorg/apache/tools/ant/types/resources/Resources$MyCollection;

    .line 84
    iget-object p1, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->this$1:Lorg/apache/tools/ant/types/resources/Resources$MyCollection;

    invoke-static {p1}, Lorg/apache/tools/ant/types/resources/Resources$MyCollection;->access$200(Lorg/apache/tools/ant/types/resources/Resources$MyCollection;)Lorg/apache/tools/ant/types/resources/Resources;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/types/resources/Resources;->access$000(Lorg/apache/tools/ant/types/resources/Resources;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->rci:Ljava/util/Iterator;

    const/4 p1, 0x0

    .line 85
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->ri:Ljava/util/Iterator;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/Resources$MyCollection;Lorg/apache/tools/ant/types/resources/Resources$1;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;-><init>(Lorg/apache/tools/ant/types/resources/Resources$MyCollection;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 88
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->ri:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 89
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->rci:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 90
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->rci:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->ri:Ljava/util/Iterator;

    .line 91
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->ri:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    goto :goto_0

    :cond_1
    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1

    .line 96
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/Resources$MyCollection$MyIterator;->ri:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 97
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 1

    .line 102
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
