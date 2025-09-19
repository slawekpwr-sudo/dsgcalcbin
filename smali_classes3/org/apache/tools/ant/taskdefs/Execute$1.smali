.class Lorg/apache/tools/ant/taskdefs/Execute$1;
.super Ljava/io/OutputStream;
.source "Execute.java"


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Execute;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Execute;)V
    .locals 0

    .line 529
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Execute$1;->this$0:Lorg/apache/tools/ant/taskdefs/Execute;

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
