.class Lbuffer/AbstractIoBuffer$2;
.super Ljava/io/OutputStream;
.source "AbstractIoBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbuffer/AbstractIoBuffer;->asOutputStream()Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbuffer/AbstractIoBuffer;


# direct methods
.method constructor <init>(Lbuffer/AbstractIoBuffer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lbuffer/AbstractIoBuffer$2;->this$0:Lbuffer/AbstractIoBuffer;

    .line 964
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 1

    .line 970
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$2;->this$0:Lbuffer/AbstractIoBuffer;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Lbuffer/AbstractIoBuffer;->put(B)Lbuffer/IoBuffer;

    return-void
.end method

.method public write([BII)V
    .locals 1

    .line 966
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$2;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/AbstractIoBuffer;->put([BII)Lbuffer/IoBuffer;

    return-void
.end method
