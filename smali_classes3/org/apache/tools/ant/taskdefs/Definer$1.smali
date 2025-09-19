.class Lorg/apache/tools/ant/taskdefs/Definer$1;
.super Ljava/lang/Object;
.source "Definer.java"

# interfaces
.implements Ljava/util/Enumeration;


# instance fields
.field private more:Z

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Definer;

.field private final synthetic val$url:Ljava/net/URL;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Definer;Ljava/net/URL;)V
    .locals 0

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->this$0:Lorg/apache/tools/ant/taskdefs/Definer;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->val$url:Ljava/net/URL;

    const/4 p1, 0x1

    .line 242
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->more:Z

    return-void
.end method


# virtual methods
.method public hasMoreElements()Z
    .locals 1

    .line 244
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->more:Z

    return v0
.end method

.method public nextElement()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 247
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->more:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 248
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->more:Z

    .line 249
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer$1;->val$url:Ljava/net/URL;

    return-object v0

    .line 251
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
