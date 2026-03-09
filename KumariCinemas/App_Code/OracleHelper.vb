Imports System.Configuration
Imports System.Data
Imports Oracle.ManagedDataAccess.Client

Public NotInheritable Class OracleHelper
    Private Sub New()
    End Sub

    Public Shared ReadOnly Property ConnectionString() As String
        Get
            Dim cs = ConfigurationManager.ConnectionStrings("OracleConnection")
            Return If(cs Is Nothing, "", cs.ConnectionString)
        End Get
    End Property

    Public Shared Function GetConnection() As OracleConnection
        Return New OracleConnection(ConnectionString)
    End Function

    Public Shared Function ExecuteQuery(sql As String, ParamArray prms() As OracleParameter) As DataTable
        Dim dt As New DataTable()
        Using conn = GetConnection()
            conn.Open()
            Using cmd As New OracleCommand(sql, conn)
                If prms IsNot Nothing Then cmd.Parameters.AddRange(prms)
                Using da As New OracleDataAdapter(cmd)
                    da.Fill(dt)
                End Using
            End Using
        End Using
        Return dt
    End Function

    Public Shared Function ExecuteNonQuery(sql As String, ParamArray prms() As OracleParameter) As Integer
        Using conn = GetConnection()
            conn.Open()
            Using cmd As New OracleCommand(sql, conn)
                If prms IsNot Nothing Then cmd.Parameters.AddRange(prms)
                Return cmd.ExecuteNonQuery()
            End Using
        End Using
    End Function
End Class
