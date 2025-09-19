.class Lorg/apache/tools/ant/types/Resource$1;
.super Ljava/lang/Object;
.source "Resource.java"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field private done:Z

.field private final synthetic this$0:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/types/Resource;)V
    .locals 0

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/Resource$1;->this$0:Lorg/apache/tools/ant/types/Resource;

    const/4 p1, 0x0

    .line 347
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/Resource$1;->done:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 349
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/Resource$1;->done:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1

    .line 352
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/Resource$1;->done:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 355
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/Resource$1;->done:Z

    .line 356
    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource$1;->this$0:Lorg/apache/tools/ant/types/Resource;

    return-object v0

    .line 353
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 1

    .line 359
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
